package dartir

type ResourceKind string

const (
	ProviderResource  ResourceKind = "provider"
	ComponentResource ResourceKind = "component"
	CustomResource    ResourceKind = "custom"
)

type ResourceClass struct {
	Name                            string
	Docs                            string
	Kind                            ResourceKind
	Imports                         []Import
	ArgsClass                       string
	HasDefaultArgs                  bool
	ArgsDocs                        string
	TokenLiteral                    string
	HasPackageRegistration          bool
	DefaultVersionLiteral           string
	DefaultPluginDownloadURLLiteral string
	AdditionalSecretOutputLiterals  []string
	ReplaceOnChangesLiterals        []string
	Outputs                         []ResourceOutput
	ConstructorAssignments          []Assignment
	// ReferenceAssignments are the output assignments for the `.reference`
	// constructor, whose only parameter is `urn`; targets therefore differ
	// from the main constructor when a field shadows `name`/`args`/`options`.
	ReferenceAssignments []Assignment
	Members              ResourceMembers
}

type ResourceOutput struct {
	Name string
	Docs string
	Type string
}
