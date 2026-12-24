// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_status_code_status_class.dart';

/// A status to accept. Either a status code class like "2xx", or an integer status code like "200".
class const ResponseStatusCode({
  /// A class of status codes to accept.
  final pulumi.Input<ResponseStatusCodeStatusClass?>? statusClass,

  /// A status code to accept.
  final pulumi.Input<int?>? statusValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusClass':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseStatusCodeStatusClass,
            String
          >(statusClass, (value) => value.wireValue),
      'statusValue': ?statusValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusClass: pulumi.decodeEnumOptionalInput(
        map['statusClass'],
        ResponseStatusCodeStatusClass.fromValue,
      ),
      statusValue: pulumi.decodeOptionalInput(
        map['statusValue'],
        pulumi.decodeInt,
      ),
    );
  }
}
