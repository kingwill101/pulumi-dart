// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plan for solution object supported by the OperationsManagement resource provider.
class const SolutionPlanResponse({
  /// name of the solution to be created. For Microsoft published solution it should be in the format of solutionType(workspaceName). SolutionType part is case sensitive. For third party solution, it can be anything.
  final pulumi.Input<String?>? name,

  /// name of the solution to enabled/add. For Microsoft published gallery solution it should be in the format of OMSGallery/&lt;solutionType&gt;. This is case sensitive
  final pulumi.Input<String?>? product,

  /// promotionCode, Not really used now, can you left as empty
  final pulumi.Input<String?>? promotionCode,

  /// Publisher name. For gallery solution, it is Microsoft.
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'product': ?product,
      'promotionCode': ?promotionCode,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
