## How to Run

1. Create a database in MySQL
2. Run `setup.sql`
3. Import data or run the dump file
4. Execute the mapping query
5. Use RBAC query to control ads access

# Facebook Ads RBAC Restructuring

## Goal
Restructure a flat CSV-loaded table (`facebook_ads`) to support **multiple role assignments** using Role-Based Access Control (RBAC).

---

## Tables

### facebook_ads
Raw ads data imported from CSV.  
Enhanced with `scope_id` to link each ad row to an access scope.

### pages
Represents campaign-level resources derived from `campaign_name`.

| id | page_name |
|----|-----------|

### scopes
Defines access boundaries.

| id | type | reference_id |
|----|------|---------------|
|    | page | pages.id      |

### roles
Predefined roles: admin, moderator, member, organizer.

### user_role_assignments
Maps users → roles → scopes.

---

## Key Design

facebook_ads → scope_id → scopes → pages  
                             ↓  
                user_role_assignments → roles

This allows:
- One user to have **multiple roles**
- Roles assigned **per campaign/page**
- Ads visibility controlled by role & scope

---

## Important Queries

### Map ads to scopes
```sql
UPDATE facebook_ads fa
JOIN pages p ON fa.campaign_name = p.page_name
JOIN scopes s ON s.type = 'page' AND s.reference_id = p.id
SET fa.scope_id = s.id;
