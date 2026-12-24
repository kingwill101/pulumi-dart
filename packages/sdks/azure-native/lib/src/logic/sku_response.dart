// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// The sku type.
class const SkuResponse({
  /// The name.
  required final pulumi.Input<String> name,

  /// The reference to plan.
  final pulumi.Input<ResourceReferenceResponse?>? plan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        ResourceReferenceResponse.fromMap,
      ),
    );
  }
}
