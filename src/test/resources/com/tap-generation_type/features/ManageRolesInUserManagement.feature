
@feature_manage_roles
Feature: ManageRolesInUserManagement

  Background: 
    Given the user is in the User Management module

  @roles_list_display
  Scenario Outline: Manage Roles in User Management Module
    When the user clicks on the Roles tab
    Then the roles list is displayed without errors
    And the roles list shows the correct Role Name, Type, and Status for each role
    And the list is scrollable if necessary

  Examples:
    | Role Name | Type   | Status  |
    | Admin     | System | Active  |
    | User      | Custom | Inactive |
    | Guest     | Public | Active  |

  @search_role
  Scenario Outline: Verify that the admin can search for a specific role using the search bar
    Given the admin clicks on the Roles tab
    When the admin enters <role_name> in the search bar
    And the admin clicks the Search button
    Then the roles list is filtered based on the search input
    And only roles matching the search criteria are displayed

    Examples:
      | role_name |
      | Admin     |

  @create_role
  Scenario Outline: Manage Roles in User Management Module
    When the admin clicks on the Roles tab
    And the admin clicks the Create button
    And the admin enters a valid Role Name as <role_name>
    And the admin optionally enters a Description as <description>
    And the admin clicks the Create button in the modal
    Then the pop-up modal should close after creation
    And the new role should appear in the roles list
    And the new role should display the correct Role Name as <role_name> and Status as Active

    Examples:
      | role_name | description                                      |
      | Admin     | This role is for managing user permissions.      |

  @update_role
  Scenario Outline: Manage Roles in User Management Module
    When the user clicks on the Roles tab
    And the user clicks the Edit icon for an existing role
    And the user modifies the Role Name and/or Description in the modal
    And the user clicks the Save button
    Then the modal closes after saving
    And the updated role details are reflected in the roles list
    And the updated Role Name and Description are displayed correctly

  Examples:
    | role_name       | role_description       |
    | Admin Role      | Full access to system  |
    | User Role       | Limited access         |

  @active-role
  Scenario Outline: Manage Roles in User Management Module
    When the admin navigates to the User Management module
    And the admin clicks on the Roles tab
    And the admin locates an inactive role in the list
    And the admin clicks the toggle button to activate the role
    Then the role status changes to Active immediately
    And the updated status is visible in the roles list
    And the admin refreshes the page
    Then the status remains Active after refreshing the page

  Examples:
    | username | password |
    | admin    | admin123 |

  @deactivate_role
  Scenario Outline: Manage Roles in User Management Module
    When the admin clicks on the Roles tab
    And the admin locates an active role in the list
    And the admin clicks the toggle button to deactivate the role
    Then the role status changes to Inactive immediately
    And the updated status is visible in the roles list
    And the admin refreshes the page
    Then the status remains Inactive after refreshing the page

  Examples:
    | role_status |
    | Active      |

  @cancel_role_creation
  Scenario Outline: Manage Roles in User Management Module
    When the admin clicks on the Roles tab
    And the admin clicks the Create button
    And the admin enters a valid Role Name
    And the admin clicks the Cancel button in the modal
    Then the pop-up modal closes without saving data
    And the roles list remains unchanged

    Examples:
      | Role Name     |
      | ValidRoleName |

  @roles_pagination
  Scenario Outline: Manage Roles in User Management Module
    When the user clicks on the Roles tab
    Then the user observes the roles list
    And the user checks for pagination controls at the bottom of the list
    When the user clicks on the next page button
    Then the user verifies that the next set of roles is displayed

  Examples:
    | username | password |
    | user1    | pass1    |

  @valid_role_creation
  Scenario Outline: Manage Roles in User Management Module
    When the user clicks the Create button
    And the user enters a valid Role Name as <role_name>
    And the user optionally enters a Description as <description>
    And the user clicks the Create button in the modal
    Then the role is created successfully with the provided Role Name
    And the description is saved correctly and displayed in the roles list

    Examples:
      | role_name | description |
      | Admin     |             |

  @role_status_update
  Scenario Outline: Manage Roles in User Management Module
    When the admin clicks on the Roles tab
    And the admin locates an active role in the list
    And the admin clicks the toggle button to deactivate the role
    Then the role status changes to Inactive immediately
    And the updated status is visible in the roles list
    When the admin clicks the toggle button again to reactivate the role
    Then the role status changes back to Active immediately

  Examples:
    | role_status |
    | active      |

  @invalid-role-creation
  Scenario Outline: Manage Roles in User Management Module
    When the admin clicks on the Roles tab
    And the admin clicks the Create button
    And the admin leaves the Role Name field empty
    And the admin enters a valid Description
    And the admin clicks the Create button in the modal
    Then the role is not created
    And a validation message is displayed indicating that Role Name is mandatory

    Examples:
      | role_name | description                                           |
      |           | This role is for managing user permissions and access levels. |

  @sort_roles
  Scenario Outline: Manage Roles in User Management Module
    When the user navigates to the User Management module
    And the user clicks on the Roles tab
    And the user clicks on the Role Name column header to sort
    Then the roles list should be sorted correctly by Role Name
    When the user clicks on the Type column header to sort
    Then the roles list should be sorted correctly by Type
    When the user clicks on the Status column header to sort
    Then the roles list should be sorted correctly by Status

  Examples:
    | action                       |
    | Navigate to the User Management module |
    | Click on the Roles tab      |
    | Click on the Role Name column header to sort |
    | Click on the Type column header to sort |
    | Click on the Status column header to sort |

@create_role_max_length
Scenario Outline: Manage Roles in User Management Module
  When the admin clicks on the Roles tab
  And the admin clicks the Create button
  And the admin enters a Role Name that is at the maximum character limit
  And the admin optionally enters a Description
  And the admin clicks the Create button in the modal
  Then the role is created successfully with the provided Role Name
  And the new role appears in the roles list with the correct details

  Examples:
    | role_name      | description |
    | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Optional description |
