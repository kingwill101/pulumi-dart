import 'package:pulumi/pulumi.dart' as pulumi;

/// ConsistencyMode of the RestorePoint. Can be specified in the input while creating a restore point. For now, only CrashConsistent is accepted as a valid input. Please refer to https://aka.ms/RestorePoints for more details.
enum ConsistencyModeTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  crashConsistent("CrashConsistent"),
  fileSystemConsistent("FileSystemConsistent"),
  applicationConsistent("ApplicationConsistent");

  static ConsistencyModeTypes fromValue(String value) => switch (value) {
    "CrashConsistent" => .crashConsistent,
    "FileSystemConsistent" => .fileSystemConsistent,
    "ApplicationConsistent" => .applicationConsistent,
    _ => throw ArgumentError('Unknown ConsistencyModeTypes value: $value'),
  };
}
