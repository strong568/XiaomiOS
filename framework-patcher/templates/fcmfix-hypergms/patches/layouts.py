def apply(root, project):
    # ---- 2) 重写 activity_main.xml（垂直布局，状态卡不可重叠）----
    ly = root / "app/src/main/res/layout/activity_main.xml"
    new_layout = (project / "resources/layout/activity_main.xml").read_text(encoding="utf-8")
    ly.write_text(new_layout)
    print("rewrote activity_main.xml (vertical header)")

    # ---- 2b) 重写 app_item.xml（弹性布局 + CheckBox 点击透传修复）----
    ai = root / "app/src/main/res/layout/app_item.xml"
    ai.parent.mkdir(parents=True, exist_ok=True)
    new_item = (project / "resources/layout/app_item.xml").read_text(encoding="utf-8")
    ai.write_text(new_item)
    print("rewrote app_item.xml (flexible layout + checkbox pass-through)")
