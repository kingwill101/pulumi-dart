// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityAssessmentMetadataPropertiesResponseResponsePublishDates({
  final pulumi.Input<String?>? gA,
  required final pulumi.Input<String> public,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gA': ?gA, 'public': public};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gA: pulumi.decodeOptionalInput(map['gA'], pulumi.decodeString),
      public: pulumi.decodeInput(map['public'], pulumi.decodeString),
    );
  }
}
