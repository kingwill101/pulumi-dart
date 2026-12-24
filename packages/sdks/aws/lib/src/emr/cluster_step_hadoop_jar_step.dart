// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStepHadoopJarStep({
  /// List of command line arguments passed to the JAR file's main function when executed.
  final pulumi.Input<List<String>?>? args,

  /// Path to a JAR file run during the step.
  required final pulumi.Input<String> jar,

  /// Name of the main class in the specified Java file. If not specified, the JAR file should specify a Main-Class in its manifest file.
  final pulumi.Input<String?>? mainClass,

  /// Key-Value map of Java properties that are set when the step runs. You can use these properties to pass key value pairs to your main function.
  final pulumi.Input<Map<String, String>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'jar': jar,
      'mainClass': ?mainClass,
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jar: pulumi.decodeInput(map['jar'], pulumi.decodeString),
      mainClass: pulumi.decodeOptionalInput(
        map['mainClass'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
