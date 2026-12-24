// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of GitSubmodulesConfig
class const GitSubmodulesConfigResponse({
  /// &lt;p&gt; Set to true to fetch Git submodules for your CodeBuild build project. &lt;/p&gt;
  final pulumi.Input<bool?>? fetchSubmodules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fetchSubmodules': ?fetchSubmodules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fetchSubmodules: pulumi.decodeOptionalInput(
        map['fetchSubmodules'],
        pulumi.decodeBool,
      ),
    );
  }
}
