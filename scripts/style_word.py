"""Remove Word layout wrappers and style actual data tables after Quarto."""
import os, sys, zipfile
from pathlib import Path
from xml.dom import minidom

paths = sys.argv[1:] or os.environ.get("QUARTO_PROJECT_OUTPUT_FILES", "").splitlines()
for name in paths:
    path = Path(name.strip())
    if path.suffix.lower() != ".docx" or not path.exists():
        continue
    with zipfile.ZipFile(path) as archive:
        parts = {n: archive.read(n) for n in archive.namelist()}
    doc = minidom.parseString(parts["word/document.xml"])
    def direct(node, tag):
        return [x for x in node.childNodes if x.nodeType == x.ELEMENT_NODE
                and x.tagName == tag]
    def element(tag, **attributes):
        item = doc.createElement(tag)
        for key, value in attributes.items():
            item.setAttribute("w:" + key, str(value))
        return item
    # Quarto puts captions/figures inside nested one-cell layout tables.
    for table in reversed(list(doc.getElementsByTagName("w:tbl"))):
        rows = direct(table, "w:tr")
        if len(rows) == 1 and len(direct(rows[0], "w:tc")) == 1:
            cell = direct(rows[0], "w:tc")[0]
            parent = table.parentNode
            for child in list(cell.childNodes):
                if child.nodeType == child.ELEMENT_NODE and child.tagName != "w:tcPr":
                    parent.insertBefore(child, table)
            parent.removeChild(table)
    for table in doc.getElementsByTagName("w:tbl"):
        props = direct(table, "w:tblPr")[0]
        for old in direct(props, "w:tblBorders"):
            props.removeChild(old)
        borders = element("w:tblBorders")
        for side in ["top", "bottom", "insideH"]:
            borders.appendChild(element("w:" + side, val="single", sz=4, color="CCD4DA"))
        for side in ["left", "right", "insideV"]:
            borders.appendChild(element("w:" + side, val="nil"))
        props.appendChild(borders)
        # Fixed width layout plus wrapping keeps columns inside the text area.
        rows = direct(table, "w:tr")
        cols = len(direct(rows[0], "w:tc"))
        weights = {4: [29, 14, 16, 41], 6: [23, 12, 15, 15, 18, 17],
                   5: [23, 12, 23, 23, 19]}.get(cols, [1] * cols)
        total = sum(weights)
        available = 9360  # 6.5 inches; fits within the 0.75-inch page margins
        widths = [round(available * weight / total) for weight in weights]
        grids = direct(table, "w:tblGrid")
        if grids:
            for old in list(grids[0].childNodes):
                grids[0].removeChild(old)
            for width in widths:
                grids[0].appendChild(element("w:gridCol", w=width))
        for row_index, row in enumerate(rows):
            rowprops = direct(row, "w:trPr")
            rp = rowprops[0] if rowprops else element("w:trPr")
            if not rowprops:
                row.insertBefore(rp, row.firstChild)
            for old in direct(rp, "w:cantSplit") + direct(rp, "w:tblHeader"):
                rp.removeChild(old)
            rp.appendChild(element("w:cantSplit"))
            if row_index == 0:
                rp.appendChild(element("w:tblHeader"))
            for col_index, cell in enumerate(direct(row, "w:tc")):
                cp = direct(cell, "w:tcPr")[0]
                for old in direct(cp, "w:tcW"):
                    cp.removeChild(old)
                cp.appendChild(element("w:tcW", w=widths[col_index], type="dxa"))
                for old in direct(cp, "w:shd"):
                    cp.removeChild(old)
                if row_index == 0:
                    cp.appendChild(element("w:shd", fill="EAF0F4"))
                for run in cell.getElementsByTagName("w:r"):
                    rprops = direct(run, "w:rPr")
                    rpr = rprops[0] if rprops else element("w:rPr")
                    if not rprops:
                        run.insertBefore(rpr, run.firstChild)
                    for old in direct(rpr, "w:sz"):
                        rpr.removeChild(old)
                    rpr.appendChild(element("w:sz", val=18))
                    if row_index == 0:
                        rpr.appendChild(element("w:b"))
    parts["word/document.xml"] = doc.toxml(encoding="UTF-8")
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as archive:
        for name, data in parts.items():
            archive.writestr(name, data)
    print("Formatted Word tables:", path)
