// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product.dart';

/// {@template pulumi_marketplace_user_solution_args_doc}
/// The set of arguments for UserSolution.
/// {@endtemplate}
/// {@macro pulumi_marketplace_user_solution_args_doc}
class const UserSolutionArgs({
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<List<Product>?>? products,

  /// The solution id
  final pulumi.Input<String?>? solutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'products':
          ?pulumi.Input.mapOptionalInputValue<
            List<Product>,
            List<Map<String, dynamic>>
          >(
            products,
            (value) => pulumi.Input.encodeList<Product, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'solutionId': ?solutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      products: pulumi.decodeOptionalInput(
        map['products'],
        (value) => pulumi.decodeObjectList(value, Product.fromMap),
      ),
      solutionId: pulumi.decodeOptionalInput(
        map['solutionId'],
        pulumi.decodeString,
      ),
    );
  }
}
