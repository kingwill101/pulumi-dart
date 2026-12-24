// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetControlControlMappingSourceSourceKeyword({
  required final pulumi.Input<String> keywordInputType,
  required final pulumi.Input<String> keywordValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keywordInputType': keywordInputType,
      'keywordValue': keywordValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keywordInputType: pulumi.decodeInput(
        map['keywordInputType'],
        pulumi.decodeString,
      ),
      keywordValue: pulumi.decodeInput(
        map['keywordValue'],
        pulumi.decodeString,
      ),
    );
  }
}
