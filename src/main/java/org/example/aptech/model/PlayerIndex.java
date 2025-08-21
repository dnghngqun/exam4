package org.example.aptech.model;

public class PlayerIndex {
    private int id;
    private int playerId;
    private int indexerId;
    private float value;

    public PlayerIndex() {
    }

    public PlayerIndex(int id, int playerId, int indexerId, float value) {
        this.id = id;
        this.playerId = playerId;
        this.indexerId = indexerId;
        this.value = value;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPlayerId() {
        return playerId;
    }

    public void setPlayerId(int playerId) {
        this.playerId = playerId;
    }

    public int getIndexerId() {
        return indexerId;
    }

    public void setIndexerId(int indexerId) {
        this.indexerId = indexerId;
    }

    public float getValue() {
        return value;
    }

    public void setValue(float value) {
        this.value = value;
    }
}