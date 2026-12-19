from PIL import Image, ImageDraw, ImageFont

W, H = 1080, 580
img = Image.new("RGB", (W, H), "#ffffff")
draw = ImageDraw.Draw(img)

font_title = ImageFont.load_default()
font_col = ImageFont.load_default()

tables = [
    ("departments", 40, 45, ["PK dept_id", "dept_name"]),
    ("instructors", 370, 45, ["PK instructor_id", "instructor_name", "FK dept_id"]),
    ("courses", 720, 45, ["PK course_code", "course_title", "credits", "FK instructor_id", "FK dept_id"]),
    ("students", 40, 310, ["PK student_id", "full_name", "email"]),
    ("student_phones", 370, 310, ["PK phone_id", "FK student_id", "phone_number"]),
    ("enrollments", 720, 310, ["PK enrollment_id", "FK student_id", "FK course_code", "semester", "grade"]),
]

coords = {}
for name, x, y, cols in tables:
    w = 275
    h = 32 + len(cols) * 24 + 8
    draw.rectangle([x, y, x + w, y + h], fill="#f8fafc", outline="#1e293b", width=2)
    draw.rectangle([x, y, x + w, y + 30], fill="#1e3a8a", outline="#1e293b", width=2)
    draw.text((x + 12, y + 9), name, fill="#ffffff", font=font_title)
    for i, col in enumerate(cols):
        cy = y + 38 + i * 24
        draw.text((x + 12, cy), col, fill="#0f172a", font=font_col)
    coords[name] = (x, y, w, h)

def draw_arrow_with_card(p1, p2, label="1 : N", color="#dc2626", offset=(0, -14)):
    x1, y1 = p1
    x2, y2 = p2
    draw.line([(x1, y1), (x2, y2)], fill=color, width=2)
    dx, dy = x2 - x1, y2 - y1
    length = max((dx * dx + dy * dy) ** 0.5, 1)
    ux, uy = dx / length, dy / length
    px, py = -uy, ux
    tip = (x2, y2)
    left = (x2 - 10 * ux + 5 * px, y2 - 10 * uy + 5 * py)
    right = (x2 - 10 * ux - 5 * px, y2 - 10 * uy - 5 * py)
    draw.polygon([tip, left, right], fill=color)
    mx = (x1 + x2) // 2 + offset[0]
    my = (y1 + y2) // 2 + offset[1]
    draw.rectangle([mx - 4, my - 2, mx + 34, my + 14], fill="#ffffff", outline=color, width=1)
    draw.text((mx + 2, my), label, fill=color, font=font_col)

d_x, d_y, d_w, d_h = coords["departments"]
i_x, i_y, i_w, i_h = coords["instructors"]
c_x, c_y, c_w, c_h = coords["courses"]
s_x, s_y, s_w, s_h = coords["students"]
sp_x, sp_y, sp_w, sp_h = coords["student_phones"]
e_x, e_y, e_w, e_h = coords["enrollments"]

draw_arrow_with_card((d_x + d_w, d_y + 42), (i_x, i_y + 42), "1 : N", offset=(-5, -16))
draw_arrow_with_card((d_x + d_w // 2, d_y + d_h), (c_x + c_w // 2, c_y + c_h), "1 : N", offset=(-10, 8))
draw_arrow_with_card((i_x + i_w, i_y + 55), (c_x, c_y + 55), "1 : N", offset=(-5, -16))
draw_arrow_with_card((s_x + s_w, s_y + 45), (sp_x, sp_y + 45), "1 : N", offset=(-5, -16))
draw_arrow_with_card((s_x + s_w // 2, s_y + s_h), (e_x + e_w // 2, e_y + e_h), "1 : N", offset=(-10, 8))
draw_arrow_with_card((c_x + 90, c_y + c_h), (e_x + 90, e_y), "1 : N", offset=(10, -6))

img.save("er_diagram.png")
print("Kardinalliqli er_diagram.png hazirdir!")
