import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of action for you dryrun job.
enum DryrunActionName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreateOrUpdate("createOrUpdate");

  static DryrunActionName fromValue(String value) => switch (value) {
    "createOrUpdate" => .valueCreateOrUpdate,
    _ => throw ArgumentError('Unknown DryrunActionName value: $value'),
  };
}
