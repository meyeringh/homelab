package test

import (
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform"
	test_structure "github.com/gruntwork-io/terratest/modules/test-structure"
)

func TestTerraformExternal(t *testing.T) {
	t.Parallel()

	// Make a copy of the terraform module to a temporary directory. This allows running multiple tests in parallel
	// against the same terraform module.
	exampleFolder := test_structure.CopyTerraformFolderToTemp(t, "../external", ".")

	terraformOptions := terraform.WithDefaultRetryableErrors(t, &terraform.Options{
		TerraformDir: exampleFolder,
		// The copy holds neither state nor tfvars; the encryption block still needs a passphrase to initialize
		EnvVars: map[string]string{"TF_VAR_state_passphrase": "validate-only-passphrase"},
	})

	terraform.Init(t, terraformOptions)
	terraform.Validate(t, terraformOptions)
}
