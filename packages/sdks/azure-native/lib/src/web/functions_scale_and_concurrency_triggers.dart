// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_scale_and_concurrency_triggers_http.dart';

/// Scale and concurrency settings for the function app triggers.
class const FunctionsScaleAndConcurrencyTriggers({
  /// Scale and concurrency settings for the HTTP trigger.
  final pulumi.Input<FunctionsScaleAndConcurrencyTriggersHttp?>? http,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsScaleAndConcurrencyTriggersHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        FunctionsScaleAndConcurrencyTriggersHttp.fromMap,
      ),
    );
  }
}
