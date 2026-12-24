// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing Cache Node for ConnectedCache resource
class const CacheNodeOldResponse({
  /// statusCode used to get code details of Mcc response object
  final pulumi.Input<String?>? statusCode,

  /// statusDetails used to get inner details of Mcc response object
  final pulumi.Input<String?>? statusDetails,

  /// statusText used to get status details in string format of Mcc response object
  final pulumi.Input<String?>? statusText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusCode': ?statusCode,
      'statusDetails': ?statusDetails,
      'statusText': ?statusText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      statusDetails: pulumi.decodeOptionalInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      statusText: pulumi.decodeOptionalInput(
        map['statusText'],
        pulumi.decodeString,
      ),
    );
  }
}
