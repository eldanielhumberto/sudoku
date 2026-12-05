using System.Collections.Generic;
using UnityEngine;

public class Scr_TableManager : MonoBehaviour
{
    private const float Spacing = 1.4f;

    private List<Vector2> _prevPositions = new List<Vector2>();
    private int[,] _matrix = new int[4, 4];

    public GameObject originCell;
    public GameObject numberCell;
    public Sprite[] sprNumbers;
    public int numbersCount = 4;

    private void Start()
    {
        for (int i = 0; i < numbersCount; i++)
        {
            int randomNumber = Random.Range(0, sprNumbers.Length);

            // Set position
            Vector2 spawnPosition = SetNumberPosition(randomNumber);

            // Instantiate the number
            GameObject number = CreateNumber(randomNumber, spawnPosition);
            _prevPositions.Add(number.transform.position);
        }
        
        for (int i = 0; i < _matrix.GetLength(0); i++)
        {
            for (int j = 0; j < _matrix.GetLength(1); j++)
            {
                Debug.Log("Position (" + i + "," + j + "):  " + _matrix[i, j]);
            }
        }
    }

    GameObject CreateNumber(int randomNumber, Vector2 spawnPosition)
    {
        GameObject newNumber = Instantiate(numberCell, spawnPosition, Quaternion.identity);

        SpriteRenderer numberSpr = newNumber.GetComponent<SpriteRenderer>();
        numberSpr.sprite = sprNumbers[randomNumber];

        return newNumber;
    }

    Vector2 SetNumberPosition(int randomNumber)
    {
        int randomX = Random.Range(0, 4), randomY = Random.Range(0, 4);
        Vector2 spawnPosition = SetPosition(randomX, randomY);

        // Doesn't repeat position
        while (_prevPositions.Contains(spawnPosition))
        {
            randomX = Random.Range(0, 4);
            randomY = Random.Range(0, 4);
            spawnPosition = SetPosition(randomX, randomY);
        }

        // Set matrix
        _matrix[randomX, randomY] = randomNumber + 1;

        return spawnPosition;
    }

    Vector2 SetPosition(int randomX, int randomY)
    {
        float posX = originCell.transform.position.x + (randomX * Spacing);
        float posY = originCell.transform.position.y + (randomY * Spacing * -1);

        return new(posX, posY);
    }
    

}
