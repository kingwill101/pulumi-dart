// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AgentOptionsResponse {
  /// The number of hugepages to allocate.
  final pulumi.Input<double> hugepagesCount;

  /// The size of the hugepages to allocate.
  final pulumi.Input<String?>? hugepagesSize;

  /// Creates a new [AgentOptionsResponse].
  /// [hugepagesCount] The number of hugepages to allocate.
  /// [hugepagesSize] The size of the hugepages to allocate.
  new({required this.hugepagesCount, pulumi.Input<String?>? hugepagesSize})
    : hugepagesSize = hugepagesSize ?? pulumi.Input.fromValue('2M');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hugepagesCount': hugepagesCount,
      'hugepagesSize': ?hugepagesSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hugepagesCount: pulumi.decodeInput(
        map['hugepagesCount'],
        pulumi.decodeNumber,
      ),
      hugepagesSize: pulumi.decodeOptionalInput(
        map['hugepagesSize'],
        pulumi.decodeString,
      ),
    );
  }
}
