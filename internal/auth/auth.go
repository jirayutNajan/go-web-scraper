// Package auth
package auth

import (
	"errors"
	"net/http"
	"strings"
)

// GetAPIKey extracts an API key from HTTP headers
// Example:
// Authorization: ApiKey [key]
func GetAPIKey(headers http.Header) (string, error) {
	val := headers.Get("Authorization")
	if val == "" {
		return "", errors.New("no authenticantion info found")
	}

	vals := strings.Split(val, " ")
	if len(vals) != 2 || vals[0] != "ApiKey" {
		return "", errors.New("malformed authentication header")
	}

	return vals[1], nil
}
