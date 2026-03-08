package com.tech.blog.entities;

public class Categrie {

    private int cid;   // PK
    private String name;
    private String description;

    public Categrie() {}

    public Categrie(int cid, String name, String description) {
        this.cid = cid;
        this.name = name;
        this.description = description;
    }

    public int getCid() {
        return cid;
    }

    public void setCid(int cid) {
        this.cid = cid;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
