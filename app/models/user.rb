class User < ApplicationRecord
    has_secure_password
    has_many :quotes, dependent: :destroy

    # email validations
    validates :fname, :lname, :email, presence: true # name email present
    validates :email, uniqueness: true # email unique, not already present in databass
    validates :email, presence: { message: "can't be blank" }, # email in correct format
                  uniqueness: { message: "has already been taken" },
                  format: { with: URI::MailTo::EMAIL_REGEXP, 
                            message: "must be a valid email address (e.g. user@example.com)" }

    # password validations
    validates :password, presence: true, length: { minimum: 8 }, if: :password_required? # password min 8 characters
    validates :password, format: {  # password include 1 lowercase, 1 uppercase, 1 number, and 1 special character
        with: /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\w\s]).+\z/, 
        message: "must include at least one lowercase letter, one uppercase letter, one number, and one special character" 
    }, if: :password_required?

    private

        # Only require password validation on create or if password is being changed
        def password_required?
            new_record? || !password.nil?
        end
end
