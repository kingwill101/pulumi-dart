// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationPlan({
  /// Specifies the name of the plan from the marketplace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specifies the product of the plan from the marketplace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> product,

  /// Specifies the promotion code to use with the plan. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `plan` is specified, legal terms must be accepted for this item on this subscription before creating the Managed Application. The `azure.marketplace.Agreement` resource or AZ CLI tool can be used to do this.
  final pulumi.Input<String?>? promotionCode,

  /// Specifies the publisher of the plan. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,

  /// Specifies the version of the plan from the marketplace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'promotionCode': ?promotionCode,
      'publisher': publisher,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
