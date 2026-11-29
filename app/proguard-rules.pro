# Arcade Galaxy: the game is plain JavaScript in assets, so only the Activity needs to be kept.
-keep class com.arcadegalaxy.app.MainActivity { *; }
# Keep JavaScript interface-related names if you ever add addJavascriptInterface.
-keepattributes JavascriptInterface
