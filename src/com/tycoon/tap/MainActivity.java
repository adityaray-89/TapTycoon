package com.tycoon.tap;
import android.app.Activity;
import android.os.Bundle;
import android.webkit.*;
public class MainActivity extends Activity {
  private WebView w;
  protected void onCreate(Bundle b) {
    super.onCreate(b);
    w = new WebView(this);
    w.getSettings().setJavaScriptEnabled(true);
    w.getSettings().setDomStorageEnabled(true);
    w.setWebChromeClient(new WebChromeClient());
    android.widget.FrameLayout f = new android.widget.FrameLayout(this);
    f.setFitsSystemWindows(true);
    f.setBackgroundColor(0xFFFFFFFF);
    f.addView(w);
    setContentView(f);
    getWindow().getDecorView().setSystemUiVisibility(0x2000 | 0x10);
    w.loadUrl("file:///android_asset/index.html");
  }
  protected void onPause() { super.onPause(); w.onPause(); }
  protected void onResume() { super.onResume(); w.onResume(); }
}
