// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiGatewayFilter({
  /// Search by id
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'search': ?search};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
