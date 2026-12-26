import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;
import 'package:pulumi_archive/index.dart' as archive;

/// Provisions the Appwrite project behind the taskboard example:
/// a project with email/password auth, a `tasks` table in a TablesDB
/// database, and an `attachments` storage bucket.
///
/// Provisioning is two-phase because Appwrite has two credential types,
/// and both phases use the default provider (configured from stack
/// config), switched between steps:
///
/// 1. With `appwrite:apiKey` + `appwrite:organizationApiKey` set to an
///    **organization API key** (and `appwrite:organizationId`), run
///    `pulumi up` with `taskboard:includeProjectResources` unset/false:
///    only the project is created.
/// 2. Create a **project API key** for the project (the API no longer
///    exposes key creation — the provider's `ProjectKey` resource can
///    only import existing keys, without their secret — so mint it in
///    the Appwrite Console or with an organization key via
///    `POST /organization/projects/<id>/keys`), then set
///    `appwrite:apiKey` to it, set `taskboard:includeProjectResources`
///    to `true`, and run `pulumi up` again: auth methods, platform,
///    bucket, database, table, columns, sites, and deployments are
///    created with the project key.
///
/// The TF provider requires `api_key` even for organization-scoped
/// calls, which is why phase 1 sets both keys to the organization key.
///
/// Optional stack config: `taskboard:region` (default `fra`),
/// `taskboard:projectId` (default `appwrite-taskboard`),
/// `taskboard:includeProjectResources` (phase gate, see above),
/// `appwrite:endpoint` (default `https://cloud.appwrite.io/v1`).
class AppwriteTaskboardStack extends pulumi.Stack {
  AppwriteTaskboardStack() {
    final config = pulumi.Config('appwrite');
    // Program-only settings live outside the provider namespace:
    // the engine rejects unknown keys in the `appwrite:` namespace
    // when configuring the default provider.
    final taskboard = pulumi.Config('taskboard');
    final region = taskboard.get('region') ?? 'fra';
    final projectId = taskboard.get('projectId') ?? 'appwrite-taskboard';
    final includeProjectResources =
        taskboard.get('includeProjectResources') == 'true';
    // Filled in during phase 2 from the getSiteDomain data source.
    pulumi.Output<String>? databaseId;
    pulumi.Output<String>? tableId;
    pulumi.Output<String>? webUrl;
    pulumi.Output<String>? webPreviewUrl;
    pulumi.Output<String>? mobileWebUrl;
    pulumi.Output<String>? mobilePreviewUrl;
    pulumi.Output<String>? serverUrl;
    pulumi.Output<String>? serverPreviewUrl;

    // Phase 1: default provider, configured from stack config with the
    // organization API key (see class doc).
    final project = appwrite.Project(
      'taskboardProject',
      args: appwrite.ProjectArgs(
        projectId: projectId.output(),
        name: 'Appwrite Taskboard'.output(),
        region: region.output(),
      ),
    );

    // Phase 2 (see class doc): project-scoped resources, authenticated
    // with the project API key from stack config (`appwrite:apiKey`).
    if (includeProjectResources) {
      appwrite.ProjectServices(
        'taskboardServices',
        args: appwrite.ProjectServicesArgs(
          projectId: project.projectId,
          account: true.output(),
          tablesdb: true.output(),
          storage: true.output(),
          sites: true.output(),
          functions: true.output(),
          users: true.output(),
          teams: true.output(),
        ),
      );

      appwrite.ProjectAuthMethods(
        'taskboardAuthMethods',
        args: appwrite.ProjectAuthMethodsArgs(
          projectId: project.projectId,
          emailPassword: true.output(),
        ),
      );

      appwrite.ProjectPlatform(
        'taskboardWeb',
        args: appwrite.ProjectPlatformArgs(
          projectId: project.projectId,
          type: 'web'.output(),
          hostname: 'taskboard-web.appwrite.network'.output(),
        ),
      );

      appwrite.ProjectPlatform(
        'taskboardMobileWeb',
        args: appwrite.ProjectPlatformArgs(
          projectId: project.projectId,
          type: 'web'.output(),
          hostname: 'taskboard-mobile-web.appwrite.network'.output(),
        ),
      );

      appwrite.StorageBucket(
        'attachments',
        args: appwrite.StorageBucketArgs(
          projectId: project.projectId,
          name: 'attachments'.output(),
          permissions: [
            'create("users")',
            'read("users")',
            'update("users")',
            'delete("users")',
          ].output(),
        ),
      );

      final database = appwrite.Tablesdb(
        'taskboard',
        args: appwrite.TablesdbArgs(
          projectId: project.projectId,
          name: 'taskboard'.output(),
        ),
      );

      final tasksTable = appwrite.TablesdbTable(
        'tasks',
        args: appwrite.TablesdbTableArgs(
          projectId: project.projectId,
          databaseId: database.tablesdbId,
          name: 'tasks'.output(),
          // Row security: rows carry their own per-user permissions for
          // read/update/delete. Creation is still gated at the table level,
          // so any signed-in user may create a row (with owner-only row
          // permissions); guests may not.
          permissions: ['create("users")'].output(),
          rowSecurity: true.output(),
        ),
      );

      appwrite.TablesdbColumn(
        'title',
        args: appwrite.TablesdbColumnArgs(
          projectId: project.projectId,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'title'.output(),
          type: 'varchar'.output(),
          size: 255.output(),
          required: true.output(),
        ),
      );

      appwrite.TablesdbColumn(
        'completed',
        args: appwrite.TablesdbColumnArgs(
          projectId: project.projectId,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'completed'.output(),
          type: 'boolean'.output(),
          required: false.output(),
          default_: 'false'.output(),
        ),
      );

      final userIdColumn = appwrite.TablesdbColumn(
        'userId',
        args: appwrite.TablesdbColumnArgs(
          projectId: project.projectId,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'userId'.output(),
          type: 'varchar'.output(),
          size: 255.output(),
          required: true.output(),
        ),
      );

      databaseId = database.tablesdbId;
      tableId = tasksTable.tablesdbTableId;

      appwrite.TablesdbIndex(
        'userIdIndex',
        args: appwrite.TablesdbIndexArgs(
          projectId: project.projectId,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'user_id_index'.output(),
          type: 'key'.output(),
          columns: ['userId'].output(),
          orders: ['asc'].output(),
        ),
        options: pulumi.CustomResourceOptions(dependsOn: [userIdColumn]),
      );

      // Project variables read by the deployed server from its
      // environment (Appwrite injects project variables into
      // Functions/Sites runtimes).
      appwrite.ProjectVariable(
        'endpointVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: project.projectId,
          key: 'APPWRITE_ENDPOINT'.output(),
          value: (config.get('endpoint') ?? 'https://cloud.appwrite.io/v1')
              .output(),
        ),
      );
      appwrite.ProjectVariable(
        'projectIdVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: project.projectId,
          key: 'APPWRITE_PROJECT_ID'.output(),
          value: project.projectId,
        ),
      );
      // The Routed server addresses the tasks table by ID at runtime.
      appwrite.ProjectVariable(
        'databaseIdVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: project.projectId,
          key: 'APPWRITE_DATABASE_ID'.output(),
          value: database.tablesdbId,
        ),
      );
      appwrite.ProjectVariable(
        'tableIdVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: project.projectId,
          key: 'APPWRITE_TABLE_ID'.output(),
          value: tasksTable.tablesdbTableId,
        ),
      );

      // Publishing targets: source archives produced by the archive
      // provider (pulumi_archive), built remotely by Appwrite Sites
      // with the commands below.
      const serverUrlConstant = 'https://taskboard-server.appwrite.network';

      const sourceExcludes = [
        '.dart_tool/**',
        '*/.dart_tool/**',
        'build/**',
        '*/build/**',
        'test/**',
        '*/test/**',
      ];

      final serverArchive = archive.File(
        'serverArchive',
        args: archive.FileArgs(
          type: 'tar.gz'.output(),
          sourceDir: pulumi.projectPath('..').output(),
          outputPath: pulumi.projectPath('build/server-source.tar.gz').output(),
          excludes: [
            'infra/**',
            'web/**',
            'mobile/**',
            ...sourceExcludes,
          ].output(),
        ),
      );
      final serverSite = appwrite.Site(
        'taskboardServerSite',
        args: appwrite.SiteArgs(
          projectId: project.projectId,
          siteId: 'taskboard-server'.output(),
          name: 'Taskboard Server'.output(),
          // SSR-capable framework so Sites executes the bundled server
          // process instead of serving static files ('other' is static).
          framework: 'jaspr'.output(),
          buildRuntime: 'flutter-3.47'.output(),
          adapter: 'ssr'.output(),
          installCommand: 'dart pub get'.output(),
          buildCommand: 'dart build cli -t server/bin/app.dart -o build'
              .output(),
          outputDirectory: 'build/bundle/bin'.output(),
        ),
        // The server-side stored startCommand (from an earlier site
        // incarnation) otherwise diffs on every preview.
        options: pulumi.CustomResourceOptions(ignoreChanges: ['startCommand']),
      );
      // Secret site variable read by the server at runtime for its
      // server-side TablesDB store (never shipped to clients). Write-only
      // value so the secret is not persisted in Pulumi state.
      appwrite.SiteVariable(
        'serverApiKeyVariable',
        args: appwrite.SiteVariableArgs(
          projectId: project.projectId,
          siteId: serverSite.siteId,
          key: 'APPWRITE_API_KEY'.output(),
          secret: true.output(),
          valueWo: (config.get('apiKey') ?? '').output(),
          valueWoVersion: 1.output(),
        ),
      );
      // Stable cookie-protection key for Routed sessions: with the same
      // key across restarts/redeploys, session cookies stay valid.
      // Set with `pulumi config set --secret taskboard:appKey <base64-32B>`.
      appwrite.SiteVariable(
        'serverAppKeyVariable',
        args: appwrite.SiteVariableArgs(
          projectId: project.projectId,
          siteId: serverSite.siteId,
          key: 'APP_KEY'.output(),
          secret: true.output(),
          valueWo: (taskboard.get('appKey') ?? '').output(),
          valueWoVersion: 1.output(),
        ),
      );
      final serverDeployment = appwrite.SiteDeployment(
        'taskboardServerDeployment',
        args: appwrite.SiteDeploymentArgs(
          projectId: project.projectId,
          siteId: serverSite.siteId,
          sourceType: 'code'.output(),
          codePath: serverArchive.outputPath,
          codeHash: serverArchive.outputSha256,
          activate: true.output(),
          waitForReady: true.output(),
          timeouts: appwrite.SiteDeploymentTimeouts(create: '30m'.output())
              .output(),
        ),
      );

      final mobileArchive = archive.File(
        'mobileArchive',
        args: archive.FileArgs(
          type: 'tar.gz'.output(),
          sourceDir: pulumi.projectPath('..').output(),
          outputPath: pulumi.projectPath('build/mobile-source.tar.gz').output(),
          excludes: ['infra/**', 'web/**', ...sourceExcludes].output(),
        ),
      );
      final mobileSite = appwrite.Site(
        'taskboardMobileSite',
        args: appwrite.SiteArgs(
          projectId: project.projectId,
          siteId: 'taskboard-mobile-web'.output(),
          name: 'Taskboard Mobile Web'.output(),
          framework: 'flutter'.output(),
          buildRuntime: 'flutter-3.47'.output(),
          adapter: 'static'.output(),
          installCommand: 'dart pub get'.output(),
          buildCommand:
              'cd mobile && flutter build web --release --dart-define=APPWRITE_PROJECT_ID=$projectId --dart-define=TASKBOARD_SERVER_URL=$serverUrlConstant'
                  .output(),
          outputDirectory: 'mobile/build/web'.output(),
        ),
      );
      final mobileDeployment = appwrite.SiteDeployment(
        'taskboardMobileDeployment',
        args: appwrite.SiteDeploymentArgs(
          projectId: project.projectId,
          siteId: mobileSite.siteId,
          sourceType: 'code'.output(),
          codePath: mobileArchive.outputPath,
          codeHash: mobileArchive.outputSha256,
          activate: true.output(),
          waitForReady: true.output(),
          timeouts: appwrite.SiteDeploymentTimeouts(create: '30m'.output())
              .output(),
        ),
      );

      final webArchive = archive.File(
        'webArchive',
        args: archive.FileArgs(
          type: 'tar.gz'.output(),
          sourceDir: pulumi.projectPath('..').output(),
          outputPath: pulumi.projectPath('build/web-source.tar.gz').output(),
          excludes: ['infra/**', 'mobile/**', ...sourceExcludes].output(),
        ),
      );
      final webSite = appwrite.Site(
        'taskboardWebSite',
        args: appwrite.SiteArgs(
          projectId: project.projectId,
          siteId: 'taskboard-web'.output(),
          name: 'Taskboard Web'.output(),
          framework: 'jaspr'.output(),
          buildRuntime: 'flutter-3.47'.output(),
          adapter: 'ssr'.output(),
          installCommand: 'dart pub get'.output(),
          buildCommand:
              'cd web && jaspr build --dart-define=APPWRITE_PROJECT_ID=$projectId --dart-define=TASKBOARD_SERVER_URL=$serverUrlConstant'
                  .output(),
          outputDirectory: 'web/build/jaspr'.output(),
        ),
      );
      final webDeployment = appwrite.SiteDeployment(
        'taskboardWebDeployment',
        args: appwrite.SiteDeploymentArgs(
          projectId: project.projectId,
          siteId: webSite.siteId,
          sourceType: 'code'.output(),
          codePath: webArchive.outputPath,
          codeHash: webArchive.outputSha256,
          activate: true.output(),
          waitForReady: true.output(),
          timeouts: appwrite.SiteDeploymentTimeouts(create: '30m'.output())
              .output(),
        ),
      );

      // Expose generated site domains as stack outputs via the
      // getSiteDomain data source (needs a key with rules.read scope).
      final webDomain = appwrite.getSiteDomainOutput(
        appwrite.GetSiteDomainArgs(
          siteId: 'taskboard-web'.output(),
          projectId: project.projectId,
        ),
        options: pulumi.InvokeOutputOptions(dependsOn: [webDeployment]),
      );
      webUrl = webDomain.apply((r) => 'https://${r.domain}');
      webPreviewUrl = webDomain.apply((r) => 'https://${r.previewDomain}');
      final mobileDomain = appwrite.getSiteDomainOutput(
        appwrite.GetSiteDomainArgs(
          siteId: 'taskboard-mobile-web'.output(),
          projectId: project.projectId,
        ),
        options: pulumi.InvokeOutputOptions(dependsOn: [mobileDeployment]),
      );
      mobileWebUrl = mobileDomain.apply((r) => 'https://${r.domain}');
      mobilePreviewUrl = mobileDomain.apply(
        (r) => 'https://${r.previewDomain}',
      );
      final serverDomain = appwrite.getSiteDomainOutput(
        appwrite.GetSiteDomainArgs(
          siteId: 'taskboard-server'.output(),
          projectId: project.projectId,
        ),
        options: pulumi.InvokeOutputOptions(dependsOn: [serverDeployment]),
      );
      serverUrl = serverDomain.apply((r) => 'https://${r.domain}');
      serverPreviewUrl = serverDomain.apply(
        (r) => 'https://${r.previewDomain}',
      );
    }

    registerOutputs(<String, Object?>{
      'endpoint': config.get('endpoint') ?? 'https://cloud.appwrite.io/v1',
      'projectId': project.projectId,
      // For local runs: export as APPWRITE_DATABASE_ID / APPWRITE_TABLE_ID
      // for the Routed server (deployed, they arrive as project variables).
      'databaseId': ?databaseId,
      'tableId': ?tableId,
      'webUrl': ?webUrl,
      'webPreviewUrl': ?webPreviewUrl,
      'mobileWebUrl': ?mobileWebUrl,
      'mobilePreviewUrl': ?mobilePreviewUrl,
      'serverUrl': ?serverUrl,
      'serverPreviewUrl': ?serverPreviewUrl,
    });
  }
}
