// Command kagent-group-access is a kagent controller that verifies OIDC tokens
// and lets each identity-provider group use only the agents it is given.
//
// It is not built yet. This placeholder keeps the module buildable, so CI has a
// package to vet and test; kagent's own controller main replaces it.
package main

import (
	"fmt"
	"os"
)

func main() {
	fmt.Fprintln(os.Stderr, "kagent-group-access: not implemented yet")
	os.Exit(1)
}
