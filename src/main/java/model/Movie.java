package model;

public class Movie {
    private String movieName;
    private int totalRating;
    private int ratingCount;
    
    public Movie() {}
    
    public Movie(String movieName) {
        this.movieName = movieName;
        this.totalRating = 0;
        this.ratingCount = 0;
    }
    
    public String getMovieName() {
        return movieName;
    }
    
    public void setMovieName(String movieName) {
        this.movieName = movieName;
    }
    
    public int getTotalRating() {
        return totalRating;
    }
    
    public void setTotalRating(int totalRating) {
        this.totalRating = totalRating;
    }
    
    public int getRatingCount() {
        return ratingCount;
    }
    
    public void setRatingCount(int ratingCount) {
        this.ratingCount = ratingCount;
    }
    
    public double getAverageRating() {
        if (ratingCount == 0) return 0.0;
        return (double) totalRating / ratingCount;
    }
    
    public void addRating(int rating) {
        this.totalRating += rating;
        this.ratingCount++;
    }
}
