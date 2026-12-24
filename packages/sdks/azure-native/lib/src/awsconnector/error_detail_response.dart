// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ErrorDetail
class const ErrorDetailResponse({
  /// &lt;p&gt;The name or code associated with the error.&lt;/p&gt;
  final pulumi.Input<String?>? errorCode,

  /// &lt;p&gt;A list of key value pairs that provides contextual information about why an error occured.&lt;/p&gt;
  final pulumi.Input<List<dynamic>?>? errorData,

  /// &lt;p&gt;A message that describes the error.&lt;/p&gt;
  final pulumi.Input<String?>? errorMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorData': ?errorData,
      'errorMessage': ?errorMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorData: pulumi.decodeOptionalInput(
        map['errorData'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
