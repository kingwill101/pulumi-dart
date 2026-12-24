// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_categories_list_result_subcategory.dart';

class const GetZeroTrustGatewayCategoriesListResult({
  /// Indicate whether the category is in beta and subject to change.
  required final pulumi.Input<bool> beta,

  /// Specify which account types can create policies for this category. `blocked` Blocks unconditionally for all accounts. `removalPending` Allows removal from policies but disables addition. `noBlock` Prevents blocking.
  /// Available values: "free", "premium", "blocked", "removalPending", "noBlock".
  required final pulumi.Input<String> class_,

  /// Provide a short summary of domains in the category.
  required final pulumi.Input<String> description,

  /// Identify this category. Only one category per ID.
  required final pulumi.Input<int> id,

  /// Specify the category name.
  required final pulumi.Input<String> name,

  /// Provide all subcategories for this category.
  required final pulumi.Input<
    List<GetZeroTrustGatewayCategoriesListResultSubcategory>
  >
  subcategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'beta': beta,
      'class': class_,
      'description': description,
      'id': id,
      'name': name,
      'subcategories':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustGatewayCategoriesListResultSubcategory>,
            List<Map<String, dynamic>>
          >(
            subcategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustGatewayCategoriesListResultSubcategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      beta: pulumi.decodeInput(map['beta'], pulumi.decodeBool),
      class_: pulumi.decodeInput(map['class'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subcategories: pulumi.decodeInput(
        map['subcategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustGatewayCategoriesListResultSubcategory.fromMap,
        ),
      ),
    );
  }
}
