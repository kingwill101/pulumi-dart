// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateHibernationOption({
  required final pulumi.Input<bool> configured,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configured': configured};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configured: pulumi.decodeInput(map['configured'], pulumi.decodeBool),
    );
  }
}
