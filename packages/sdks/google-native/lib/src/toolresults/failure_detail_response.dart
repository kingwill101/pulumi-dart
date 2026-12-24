// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for an outcome with a FAILURE outcome summary.
class const FailureDetailResponse({
  /// If the failure was severe because the system (app) under test crashed.
  required final pulumi.Input<bool> crashed,

  /// If the device ran out of memory during a test, causing the test to crash.
  required final pulumi.Input<bool> deviceOutOfMemory,

  /// If the Roboscript failed to complete successfully, e.g., because a Roboscript action or assertion failed or a Roboscript action could not be matched during the entire crawl.
  required final pulumi.Input<bool> failedRoboscript,

  /// If an app is not installed and thus no test can be run with the app. This might be caused by trying to run a test on an unsupported platform.
  required final pulumi.Input<bool> notInstalled,

  /// If a native process (including any other than the app) crashed.
  required final pulumi.Input<bool> otherNativeCrash,

  /// If the test overran some time limit, and that is why it failed.
  required final pulumi.Input<bool> timedOut,

  /// If the robo was unable to crawl the app; perhaps because the app did not start.
  required final pulumi.Input<bool> unableToCrawl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crashed': crashed,
      'deviceOutOfMemory': deviceOutOfMemory,
      'failedRoboscript': failedRoboscript,
      'notInstalled': notInstalled,
      'otherNativeCrash': otherNativeCrash,
      'timedOut': timedOut,
      'unableToCrawl': unableToCrawl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crashed: pulumi.decodeInput(map['crashed'], pulumi.decodeBool),
      deviceOutOfMemory: pulumi.decodeInput(
        map['deviceOutOfMemory'],
        pulumi.decodeBool,
      ),
      failedRoboscript: pulumi.decodeInput(
        map['failedRoboscript'],
        pulumi.decodeBool,
      ),
      notInstalled: pulumi.decodeInput(map['notInstalled'], pulumi.decodeBool),
      otherNativeCrash: pulumi.decodeInput(
        map['otherNativeCrash'],
        pulumi.decodeBool,
      ),
      timedOut: pulumi.decodeInput(map['timedOut'], pulumi.decodeBool),
      unableToCrawl: pulumi.decodeInput(
        map['unableToCrawl'],
        pulumi.decodeBool,
      ),
    );
  }
}
