package com.paragsapplication.app

import android.content.ContentResolver
import android.content.Context
import android.media.RingtoneManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.TimeZone

class MainActivity: FlutterActivity() {
    // Channel names
    private val TIMEZONE_CHANNEL = "samples.flutter.dev/timezone"
    private val NOTIFICATION_CHANNEL = "dexterx.dev/flutter_local_notifications"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        // Timezone method channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, TIMEZONE_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getTimeZoneName" -> {
                    val timezone = TimeZone.getDefault().id
                    result.success(timezone)
                }
                else -> result.notImplemented()
            }
        }

        // Notification sound/drawable method channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, NOTIFICATION_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "drawableToUri" -> {
                    val resourceId = resources.getIdentifier(
                        call.arguments as String, 
                        "drawable", 
                        packageName
                    )
                    result.success(resourceToUriString(applicationContext, resourceId))
                }
                "getAlarmUri" -> {
                    result.success(
                        RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM).toString()
                    )
                }
                "getNotificationUri" -> {
                    result.success(
                        RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION).toString()
                    )
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun resourceToUriString(context: Context, resId: Int): String? {
        return if (resId == 0) {
            null
        } else {
            (ContentResolver.SCHEME_ANDROID_RESOURCE + "://" +
                    context.resources.getResourcePackageName(resId) + "/" +
                    context.resources.getResourceTypeName(resId) + "/" +
                    context.resources.getResourceEntryName(resId))
        }
    }
}