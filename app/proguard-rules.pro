# Keep JavascriptInterface methods used by WebView
-keepclassmembers class kr.nanalab.smartqr.MainActivity$QrDownloadBridge {
    @android.webkit.JavascriptInterface <methods>;
}
