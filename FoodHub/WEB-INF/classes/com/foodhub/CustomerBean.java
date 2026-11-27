
package com.foodhub;

public class CustomerBean
{
    private int customer_id;
    private String name;
    private String email;

    public CustomerBean()
    {
    }

    public void setCustomer_id(int customer_id)
    {
        this.customer_id = customer_id;
    }

    public void setName(String name)
    {
        this.name = name;
    }

    public void setEmail(String email)
    {
        this.email = email;
    }

    public int getCustomer_id()
    {
        return customer_id;
    }

    public String getName()
    {
        return name;
    }

    public String getEmail()
    {
        return email;
    }
}
