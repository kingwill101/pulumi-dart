// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_manager_for_agriculture_solution_response.dart';

/// Result data returned by listAgriServiceAvailableSolutions.
class const ListAgriServiceAvailableSolutionsResult({
  /// Agri solutions list.
  final List<DataManagerForAgricultureSolutionResponse>? solutions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'solutions': ?switch (solutions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DataManagerForAgricultureSolutionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      solutions: pulumi.decodeOptional(
        map['solutions'],
        (value) => pulumi.decodeObjectList(
          value,
          DataManagerForAgricultureSolutionResponse.fromMap,
        ),
      ),
    );
  }
}
