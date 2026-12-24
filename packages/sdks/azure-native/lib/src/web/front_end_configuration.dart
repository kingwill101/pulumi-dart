// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'front_end_service_type.dart';

class const FrontEndConfiguration({
  final pulumi.Input<FrontEndServiceType?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?pulumi.Input.mapOptionalInputValue<FrontEndServiceType, String>(
        kind,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeEnumOptionalInput(
        map['kind'],
        FrontEndServiceType.fromValue,
      ),
    );
  }
}
