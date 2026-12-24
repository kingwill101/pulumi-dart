// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SdkvoiceGlobalSettingsVoiceConnector({
  /// The S3 bucket that stores the Voice Connector's call detail records.
  final pulumi.Input<String?>? cdrBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cdrBucket': ?cdrBucket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdrBucket: pulumi.decodeOptionalInput(
        map['cdrBucket'],
        pulumi.decodeString,
      ),
    );
  }
}
