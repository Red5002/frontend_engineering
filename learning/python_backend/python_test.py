request = {
    "password":"   bigB00tyLatinas  ",
    "email":"user@example.com"
}

def register_user(request):
    email = request.get("email")
    password = request.get("password")

    if not isinstance(email, str) :
         return {
            "status":400,
            "message":"Email can only be of string type."
        }
    
    cleaned_email = email.strip().lower()
    
    if cleaned_email == "" or "@" not in cleaned_email:
        return {
            "status":400,
            "message":"Invalid email."
        }

    if not isinstance(password, str) or password.strip() == "":
        return {
            "status":400,
            "message":"Invalid password."
        }

    return {
        "status":201,
        "message":"email successfully registered."
    }


print(register_user(request)) #for debugging purpose :)
register_user(request)