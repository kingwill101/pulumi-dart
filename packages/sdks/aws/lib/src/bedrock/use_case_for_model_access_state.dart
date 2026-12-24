// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UseCaseForModelAccess resources.
class const UseCaseForModelAccessState({
  /// Form data from the Anthropic first time user request. See also the example [payload](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_PutUseCaseForModelAccess.html#API_PutUseCaseForModelAccess_Examples).
  final pulumi.Input<String?>? formData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'formData': ?formData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      formData: pulumi.decodeOptionalInput(
        map['formData'],
        pulumi.decodeString,
      ),
    );
  }
}
