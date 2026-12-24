// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input only. Options for job processing.
class const ProcessingOptionsResponse({
  /// Optional. If set to `true`, the service does not attempt to resolve a more precise address for the job.
  required final pulumi.Input<bool> disableStreetAddressResolution,

  /// Optional. Option for job HTML content sanitization. Applied fields are: * description * applicationInfo.instruction * incentives * qualifications * responsibilities HTML tags in these fields may be stripped if sanitiazation is not disabled. Defaults to HtmlSanitization.SIMPLE_FORMATTING_ONLY.
  required final pulumi.Input<String> htmlSanitization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableStreetAddressResolution': disableStreetAddressResolution,
      'htmlSanitization': htmlSanitization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableStreetAddressResolution: pulumi.decodeInput(
        map['disableStreetAddressResolution'],
        pulumi.decodeBool,
      ),
      htmlSanitization: pulumi.decodeInput(
        map['htmlSanitization'],
        pulumi.decodeString,
      ),
    );
  }
}
