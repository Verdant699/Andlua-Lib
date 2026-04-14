-- TEST INJECTION FILE
-- This file will be downloaded and injected

require "import"
import "android.widget.*"
import "android.view.*"
import "android.graphics.*"

-- Show a toast to confirm it loaded
Toast.makeText(activity, "✅ TEST INJECTION SUCCESSFUL! File loaded and running!", Toast.LENGTH_LONG).show()

-- Create a simple floating window to show it worked
local layout = LinearLayout(activity)
layout.setOrientation(LinearLayout.VERTICAL)
layout.setPadding(30, 30, 30, 30)
layout.setBackgroundColor(0xCC000000)

local title = TextView(activity)
title.setText("🎯 INJECTION TEST")
title.setTextColor(0xFF00FF00)
title.setTextSize(20)
title.setGravity(Gravity.CENTER)

local msg = TextView(activity)
msg.setText("\nFile loaded successfully!\n\nScript: " .. debug.getinfo(1).source)
msg.setTextColor(0xFFFFFFFF)
msg.setTextSize(14)
msg.setGravity(Gravity.CENTER)

local closeBtn = Button(activity)
closeBtn.setText("CLOSE")
closeBtn.setOnClickListener(function()
  dialog.dismiss()
end)

layout.addView(title)
layout.addView(msg)
layout.addView(closeBtn)

local dialog = Dialog(activity)
dialog.setContentView(layout)
dialog.setCancelable(true)
dialog.show()

-- Also print to console
print("✅ TEST INJECTION COMPLETE!")
print("File path: " .. debug.getinfo(1).source)