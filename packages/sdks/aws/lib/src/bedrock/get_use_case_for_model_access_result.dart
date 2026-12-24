// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUseCaseForModelAccess.
class const GetUseCaseForModelAccessResult({
  /// Form data as JSON from the Anthropic first time user request.
  final String? formData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'formData': ?formData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      formData: pulumi.decodeOptional(map['formData'], pulumi.decodeString),
    );
  }
}
