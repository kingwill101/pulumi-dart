// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorDataSharingPreference({
  /// Whether you are sharing data with Rekognition to improve model performance.
  required final pulumi.Input<bool> optIn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'optIn': optIn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(optIn: pulumi.decodeInput(map['optIn'], pulumi.decodeBool));
  }
}
