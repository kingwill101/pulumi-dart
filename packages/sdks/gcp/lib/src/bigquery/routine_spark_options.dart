// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutineSparkOptions({
  /// Archive files to be extracted into the working directory of each executor. For more information about Apache Spark, see Apache Spark.
  final pulumi.Input<List<String>?>? archiveUris,

  /// Fully qualified name of the user-provided Spark connection object.
  /// Format: "projects/{projectId}/locations/{locationId}/connections/{connectionId}"
  final pulumi.Input<String?>? connection,

  /// Custom container image for the runtime environment.
  final pulumi.Input<String?>? containerImage,

  /// Files to be placed in the working directory of each executor. For more information about Apache Spark, see Apache Spark.
  final pulumi.Input<List<String>?>? fileUris,

  /// JARs to include on the driver and executor CLASSPATH. For more information about Apache Spark, see Apache Spark.
  final pulumi.Input<List<String>?>? jarUris,

  /// The fully qualified name of a class in jarUris, for example, com.example.wordcount.
  /// Exactly one of mainClass and mainJarUri field should be set for Java/Scala language type.
  final pulumi.Input<String?>? mainClass,

  /// The main file/jar URI of the Spark application.
  /// Exactly one of the definitionBody field and the mainFileUri field must be set for Python.
  /// Exactly one of mainClass and mainFileUri field should be set for Java/Scala language type.
  final pulumi.Input<String?>? mainFileUri,

  /// Configuration properties as a set of key/value pairs, which will be passed on to the Spark application.
  /// For more information, see Apache Spark and the procedure option list.
  /// An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Python files to be placed on the PYTHONPATH for PySpark application. Supported file types: .py, .egg, and .zip. For more information about Apache Spark, see Apache Spark.
  final pulumi.Input<List<String>?>? pyFileUris,

  /// Runtime version. If not specified, the default runtime version is used.
  final pulumi.Input<String?>? runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveUris': ?archiveUris,
      'connection': ?connection,
      'containerImage': ?containerImage,
      'fileUris': ?fileUris,
      'jarUris': ?jarUris,
      'mainClass': ?mainClass,
      'mainFileUri': ?mainFileUri,
      'properties': ?properties,
      'pyFileUris': ?pyFileUris,
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveUris: pulumi.decodeOptionalInput(
        map['archiveUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connection: pulumi.decodeOptionalInput(
        map['connection'],
        pulumi.decodeString,
      ),
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      fileUris: pulumi.decodeOptionalInput(
        map['fileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jarUris: pulumi.decodeOptionalInput(
        map['jarUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mainClass: pulumi.decodeOptionalInput(
        map['mainClass'],
        pulumi.decodeString,
      ),
      mainFileUri: pulumi.decodeOptionalInput(
        map['mainFileUri'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pyFileUris: pulumi.decodeOptionalInput(
        map['pyFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
