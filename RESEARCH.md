level 4:
1. in the fake store api, the login request returns only the token, without any user details .. in contrast the dummyjson login response includes user data with the token

2.  Fake Store has no /auth/me endpoint: because it is an experimental interface that doesn't provide endpoint

 find which user logged in: we decode the JWT payload, read the user related field and then invoke GET /users/{id}
 
 JWT: (json web token ) a token format consists of 3 parts separated by dots : header _ payload _ signature
 
  inside its payload: information encoded in "Base64Url" .. anyone can decode it and read its content by pasting it into "jwt.io"
  
  3. from:https:"//fakestoreapi.com/users: "username":"mor_2314","password":"83r5^_"
 