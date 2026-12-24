// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SpringCloudApplicationLiveView resources.
class const SpringCloudApplicationLiveViewState({
  /// The name which should be used for this Spring Cloud Application Live View. Changing this forces a new Spring Cloud Application Live View to be created. The only possible value is `default`.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Application Live View to be created.
  final pulumi.Input<String?>? springCloudServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'springCloudServiceId': ?springCloudServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudServiceId: pulumi.decodeOptionalInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
