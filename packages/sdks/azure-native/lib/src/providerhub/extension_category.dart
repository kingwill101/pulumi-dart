import 'package:pulumi/pulumi.dart' as pulumi;

enum ExtensionCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  resourceCreationValidate("ResourceCreationValidate"),
  resourceCreationBegin("ResourceCreationBegin"),
  resourceCreationCompleted("ResourceCreationCompleted"),
  resourceReadValidate("ResourceReadValidate"),
  resourceReadBegin("ResourceReadBegin"),
  resourcePatchValidate("ResourcePatchValidate"),
  resourcePatchCompleted("ResourcePatchCompleted"),
  resourceDeletionValidate("ResourceDeletionValidate"),
  resourceDeletionBegin("ResourceDeletionBegin"),
  resourceDeletionCompleted("ResourceDeletionCompleted"),
  resourcePostAction("ResourcePostAction"),
  subscriptionLifecycleNotification("SubscriptionLifecycleNotification"),
  resourcePatchBegin("ResourcePatchBegin"),
  resourceMoveBegin("ResourceMoveBegin"),
  resourceMoveCompleted("ResourceMoveCompleted"),
  bestMatchOperationBegin("BestMatchOperationBegin"),
  subscriptionLifecycleNotificationDeletion(
    "SubscriptionLifecycleNotificationDeletion",
  );

  static ExtensionCategory fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "ResourceCreationValidate" => .resourceCreationValidate,
    "ResourceCreationBegin" => .resourceCreationBegin,
    "ResourceCreationCompleted" => .resourceCreationCompleted,
    "ResourceReadValidate" => .resourceReadValidate,
    "ResourceReadBegin" => .resourceReadBegin,
    "ResourcePatchValidate" => .resourcePatchValidate,
    "ResourcePatchCompleted" => .resourcePatchCompleted,
    "ResourceDeletionValidate" => .resourceDeletionValidate,
    "ResourceDeletionBegin" => .resourceDeletionBegin,
    "ResourceDeletionCompleted" => .resourceDeletionCompleted,
    "ResourcePostAction" => .resourcePostAction,
    "SubscriptionLifecycleNotification" => .subscriptionLifecycleNotification,
    "ResourcePatchBegin" => .resourcePatchBegin,
    "ResourceMoveBegin" => .resourceMoveBegin,
    "ResourceMoveCompleted" => .resourceMoveCompleted,
    "BestMatchOperationBegin" => .bestMatchOperationBegin,
    "SubscriptionLifecycleNotificationDeletion" =>
      .subscriptionLifecycleNotificationDeletion,
    _ => throw ArgumentError('Unknown ExtensionCategory value: $value'),
  };
}
