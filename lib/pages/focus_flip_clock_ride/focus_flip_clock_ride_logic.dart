import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class FocusFlipClockRideLogic extends GetxController {

  var lrcjuxbgp = RxBool(false);
  var cjyozaesxl = RxBool(true);
  var lthcgwqp = RxString("");
  var zgsxblvq = RxBool(false);
  var zhodyl = RxBool(true);
  final uqrotydg = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    ontldb();
  }


  Future<void> ontldb() async {
    zgsxblvq.value = true;
    zhodyl.value = true;
    cjyozaesxl.value = false;

    uqrotydg.post("https://d1tjyzdm8hu64g.cloudfront.net/QIQgrBsOxPUvo5",data: await idvshjtgbf()).then((value) {
      var mslngbqf = value.data["mslngbqf"] as String;
      var txpm = value.data["txpm"] as bool;
      if (txpm) {
        lthcgwqp.value = mslngbqf;
        yimblj();
      } else {
        cqadf();
      }
    }).catchError((e) {
      cjyozaesxl.value = true;
      zhodyl.value = true;
      zgsxblvq.value = false;
    });
  }

  Future<Map<String, dynamic>> idvshjtgbf() async {
    final DeviceInfoPlugin uyrw = DeviceInfoPlugin();
    PackageInfo yroxvi_wzgtuskb = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var rpsuqaoy = Platform.localeName;
    var cLmW = currentTimeZone;

    var DdzWfH = yroxvi_wzgtuskb.packageName;
    var SyiYE = yroxvi_wzgtuskb.version;
    var dRWL = yroxvi_wzgtuskb.buildNumber;

    var pHGWsEC = yroxvi_wzgtuskb.appName;
    var CEHbRIM = "";
    var Azat  = "";
    var qYLWca = "";
    var bpsx = "";
    var uzwfivt = "";
    var vcxbreul = "";
    var exlosghv = "";


    var bNha = "";
    var GYsoRkt = false;

    if (GetPlatform.isAndroid) {
      bNha = "android";
      var uwltei = await uyrw.androidInfo;

      qYLWca = uwltei.brand;

      CEHbRIM  = uwltei.model;
      Azat = uwltei.id;

      GYsoRkt = uwltei.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      bNha = "ios";
      var lpbexrkgna = await uyrw.iosInfo;
      qYLWca = lpbexrkgna.name;
      CEHbRIM = lpbexrkgna.model;

      Azat = lpbexrkgna.identifierForVendor ?? "";
      GYsoRkt  = lpbexrkgna.isPhysicalDevice;
    }
    var res = {
      "pHGWsEC": pHGWsEC,
      "SyiYE": SyiYE,
      "exlosghv" : exlosghv,
      "DdzWfH": DdzWfH,
      "bNha": bNha,
      "CEHbRIM": CEHbRIM,
      "cLmW": cLmW,
      "qYLWca": qYLWca,
      "Azat": Azat,
      "rpsuqaoy": rpsuqaoy,
      "GYsoRkt": GYsoRkt,
      "bpsx" : bpsx,
      "dRWL": dRWL,
      "uzwfivt" : uzwfivt,
      "vcxbreul" : vcxbreul,

    };
    return res;
  }

  Future<void> cqadf() async {
    Get.offNamed("/home");
  }

  Future<void> yimblj() async {
    Get.offNamed("/focus_round");
  }

}
