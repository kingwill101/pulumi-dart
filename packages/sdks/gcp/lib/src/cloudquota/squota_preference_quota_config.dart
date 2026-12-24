// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SQuotaPreferenceQuotaConfig({
  /// The annotations map for clients to store small amounts of arbitrary data. Do not put PII or other sensitive information here. See https://google.aip.dev/128#annotations.
  /// An object containing a list of "key: value" pairs. Example: `{ "name": "wrench", "mass": "1.3kg", "count": "3" }`.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// (Output)
  /// Granted quota value.
  final pulumi.Input<String?>? grantedValue,

  /// The preferred value. Must be greater than or equal to -1. If set to -1, it means the value is "unlimited".
  required final pulumi.Input<String> preferredValue,

  /// (Output)
  /// The origin of the quota preference request.
  final pulumi.Input<String?>? requestOrigin,

  /// (Output)
  /// Optional details about the state of this quota preference.
  final pulumi.Input<String?>? stateDetail,

  /// (Output)
  /// The trace id that the Google Cloud uses to provision the requested quota. This trace id may be used by the client to contact Cloud support to track the state of a quota preference request. The trace id is only produced for increase requests and is unique for each request. The quota decrease requests do not have a trace id.
  final pulumi.Input<String?>? traceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'grantedValue': ?grantedValue,
      'preferredValue': preferredValue,
      'requestOrigin': ?requestOrigin,
      'stateDetail': ?stateDetail,
      'traceId': ?traceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      grantedValue: pulumi.decodeOptionalInput(
        map['grantedValue'],
        pulumi.decodeString,
      ),
      preferredValue: pulumi.decodeInput(
        map['preferredValue'],
        pulumi.decodeString,
      ),
      requestOrigin: pulumi.decodeOptionalInput(
        map['requestOrigin'],
        pulumi.decodeString,
      ),
      stateDetail: pulumi.decodeOptionalInput(
        map['stateDetail'],
        pulumi.decodeString,
      ),
      traceId: pulumi.decodeOptionalInput(map['traceId'], pulumi.decodeString),
    );
  }
}
