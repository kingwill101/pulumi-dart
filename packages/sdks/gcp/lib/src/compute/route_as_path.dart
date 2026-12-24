// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteAsPath({
  /// (Output)
  /// The AS numbers of the AS Path.
  final pulumi.Input<List<int>?>? asLists,

  /// (Output)
  /// The type of the AS Path, which can be one of the following values:
  /// - 'AS_SET': unordered set of autonomous systems that the route in has traversed
  /// - 'AS_SEQUENCE': ordered set of autonomous systems that the route has traversed
  /// - 'AS_CONFED_SEQUENCE': ordered set of Member Autonomous Systems in the local confederation that the route has traversed
  /// - 'AS_CONFED_SET': unordered set of Member Autonomous Systems in the local confederation that the route has traversed
  final pulumi.Input<String?>? pathSegmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asLists': ?asLists,
      'pathSegmentType': ?pathSegmentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asLists: pulumi.decodeOptionalInput(
        map['asLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      pathSegmentType: pulumi.decodeOptionalInput(
        map['pathSegmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
