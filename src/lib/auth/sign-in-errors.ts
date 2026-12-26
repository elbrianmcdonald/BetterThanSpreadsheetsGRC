/**
 * Reasons a sign-in can fail. NextAuth only passes a short code to the browser
 * (it is visible in the URL), so the login page looks up the message here.
 */
export const SIGN_IN_ERRORS = {
  // The same for an unknown email, so that it doesn't reveal who has an account
  invalid_credentials: "Incorrect email or password.",
  locked: "Too many failed sign-in attempts. Try again in 15 minutes.",
  no_access:
    "Your account is disabled or isn't assigned to a company. Contact your administrator.",
} as const;

export type SignInErrorCode = keyof typeof SIGN_IN_ERRORS;

export function signInErrorMessage(code: string | undefined): string {
  return code && Object.hasOwn(SIGN_IN_ERRORS, code)
    ? SIGN_IN_ERRORS[code as SignInErrorCode]
    : "Sign-in failed because of a problem on the server. Please try again later.";
}
