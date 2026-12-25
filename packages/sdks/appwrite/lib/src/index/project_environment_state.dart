import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectEnvironment resources.
class const ProjectEnvironmentState({
  /// The environment creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The environment name.
  final pulumi.Input<String?>? name,

  /// The environment ID, unique within the project, such as `staging`. Requests act in the environment when they send the project's ID in the `X-Appwrite-Project` header and this one in `X-Appwrite-Environment`. Lowercase letters, digits and hyphens, not starting with a hyphen, at most 36 characters. Generated when left out. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectEnvironmentId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The types of resource to copy from the project when the environment is created: `user`, `team`, `membership`, `auth-methods`, `policies`, `oauth2-provider`, `database`, `documentsdb`, `vectorsdb`, `table`, `collection`, `column`, `attribute`, `index`, `row`, `document`, `bucket`, `file`, `function`, `environment-variable`, `deployment`, `site`, `site-variable`, `site-deployment`, `provider`, `topic`, `subscriber`, `platform`, `smtp`, `project-variable`, `project-protocols`, `project-labels`, `project-services`, `project-email-template`. A structural type such as `database` or `bucket` copies the structure and its settings; `row`, `file`, `user`, `membership`, `deployment` and `site-deployment` copy what it holds. `user` copies the 90 newest users only, so an environment, which can hold 100, keeps room for test accounts; the memberships of users left behind are not copied. The copy runs in the background after the environment is created, so the apply finishes before it does. Left out, the environment starts empty. The copy is only made at creation, so changing this on an environment Terraform created forces a new resource to be created, which deletes the environment and copies the project again. On an imported environment, setting it is recorded without copying anything.
  final pulumi.Input<List<String>?>? resources,

  /// The environment last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'name': ?name,
      'projectEnvironmentId': ?projectEnvironmentId,
      'projectId': ?projectId,
      'resources': ?resources,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectEnvironmentId: pulumi.decodeOptionalInput(
        map['projectEnvironmentId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
