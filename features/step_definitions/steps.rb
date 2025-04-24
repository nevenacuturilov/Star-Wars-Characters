When(/^I go to the site$/) do
  visit root_path
end

Then(/^I should be on the login page$/) do
  expect(page).to have_content("Sign in")
  expect(page).to have_content("Email")
  expect(page).to have_content("Password")
end

When(/^I go to the registration page$/) do
  visit new_user_registration_path
end

Then(/^I should see the registration page content$/) do
  expect(page).to have_content("Sign up")
  expect(page).to have_content("Email")
  expect(page).to have_content("Password")
  expect(page).to have_content("Password confirmation")
end
